From: "andre-vspry" <andre-vspry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetch-instance-ssh-keys.service on GCP with 21.11 shows failed when there is no metadata for sshKeys
Date: Mon, 14 Feb 2022 00:33:20 +0000
Message-ID: <159921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159921
X-GitHub-Login: andre-vspry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fetch-instance-ssh-keys.service on GCP with 21.11 shows failed when there is no metadata for sshKeys

### Steps To Reproduce
Steps to reproduce the behavior:

`flake.nix`
```nix
{
  description = "gcp nixos 21.11 test";

  inputs = {
    nixpkgs.url = github:NixOS/nixpkgs/nixos-21.11;
  };

  outputs = inputs:
    let
      system = "x86_64-linux";
      pkgs = inputs.nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations."gcp-21.11" = inputs.nixpkgs.lib.nixosSystem {
        inherit system;

        modules = [
          ./configuration.nix
        ];
      };

      devShell.${system} = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [ google-cloud-sdk jq ];

        PROJECT_ID = "xxxxxx-test";
        PROJECT_NUMBER = "11111111111111";
        BUCKET = "nixos-images-xxxxxx";
        REGION = "australia-southeast1";
        ZONE = "australia-southeast1-b";
      };
    };
}
```

`confiuration.nix`
```nix
{ config, lib, pkgs, modulesPath, ... }:
{
  imports = [
    (modulesPath + "/virtualisation/google-compute-image.nix")
  ];

  # users.users.root.openssh.authorizedKeys.keys = [
  #   "ecdsa-sha2-nistp256 AAAAxxxxxxxxxxxxxxxxxxxx= user"
  # ];
}
```

1. shell
```sh
nix develop
```
2. authenticate, create a bucket and give yourself object admin permissions with gcloud
3. build the image
```sh
IMAGE=$(nix build --no-link --json '.#nixosConfigurations."gcp-21.11".config.system.build.googleComputeImage' | jq -r '.[0].outputs.out' | xargs -IX find X -type f)
```
4. upload to bucket
```sh
gsutil cp "${IMAGE}" "gs://${BUCKET}"
```
5. create the image
```sh
IMAGE_NAME=$(basename "${IMAGE}" | cut -d- -f1-3 | tr '.' '-')
gcloud compute images create "${IMAGE_NAME}" --project="${PROJECT_ID}" --family=nixos --source-uri=https://storage.googleapis.com/${BUCKET}/$(basename "${IMAGE}") --storage-location="${REGION}"
```
6. create the instance
```sh
gcloud compute instances create "instance-${IMAGE_NAME}" --project="${PROJECT_ID}" --zone="${ZONE}" --machine-type=n2-standard-4 --network-interface=network-tier=PREMIUM,subnet=default --no-restart-on-failure --maintenance-policy=TERMINATE --preemptible --service-account="${PROJECT_NUMBER}-compute@developer.gserviceaccount.com" --scopes=https://www.googleapis.com/auth/devstorage.read_only,https://www.googleapis.com/auth/logging.write,https://www.googleapis.com/auth/monitoring.write,https://www.googleapis.com/auth/servicecontrol,https://www.googleapis.com/auth/service.management.readonly,https://www.googleapis.com/auth/trace.append --tags=allow-ssh --create-disk="auto-delete=yes,boot=yes,device-name=instance-${IMAGE_NAME},image=projects/${PROJECT_ID}/global/images/${IMAGE_NAME},mode=rw,size=50,type=projects/${PROJECT_ID}/zones/${ZONE}/diskTypes/pd-ssd" --reservation-affinity=any --metadata "enable-oslogin=TRUE"
```
7. observe the logs on the console
```sh
gcloud compute --project="${PROJECT_ID}" instances get-serial-port-output "instance-${IMAGE_NAME}" --zone="${ZONE}" --port=1
```

### Expected behavior
Normal boot without any failed services.

### Screenshots
```sh
systemctl | grep fetch
```
```console
● fetch-instance-ssh-keys.service   loaded failed failed    Fetch host keys and authorized_keys for root user
```

```sh
curl http://metadata.google.internal/computeMetadata/v1/instance/attributes/ -H 'Metadata-Flavor: Google'
```

shows only `enable-oslogin` so the wget of `http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys` fails.


```sh
sudo journalctl -u fetch-instance-ssh-keys.service
```
```console
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[771]: Fetching authorized keys...
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[774]: --2022-02-13 23:38:09--  http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[774]: Resolving metadata.google.internal (metadata.google.internal)... 169.254.169.254
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[774]: Connecting to metadata.google.internal (metadata.google.internal)|169.254.169.254|:80... connected.
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[774]: HTTP request sent, awaiting response... 404 Not Found
Feb 13 23:38:09 localhost p2lywhlys1d4cp7w508anmc5jigxcc9l-fetch-instance-ssh-keys[774]: 2022-02-13 23:38:09 ERROR 404: Not Found.
Feb 13 23:38:09 localhost systemd[1]: fetch-instance-ssh-keys.service: Main process exited, code=exited, status=8/n/a
Feb 13 23:38:09 localhost systemd[1]: fetch-instance-ssh-keys.service: Failed with result 'exit-code'.
Feb 13 23:38:09 localhost systemd[1]: Failed to start Fetch host keys and authorized_keys for root user.
```


### Additional context
Referred from discussion about new agent at #150837

### Notify maintainers
@flokli @jonringer

cc: @NinjaTrappeur @abbradar 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335883.7adc9c14ec7"`
 - channels(user): `"home-manager-21.11, unstable-22.05pre353535.48d63e924a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159921
