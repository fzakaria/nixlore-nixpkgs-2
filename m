From: "i10416" <i10416@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Fri, 12 Jan 2024 13:50:33 +0000
Message-ID: <218813.c1889260194@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-1889260194
X-GitHub-Login: i10416
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The steps to reproduce:
```sh
git clone  git@github.com:NixOS/nixpkgs.git && cd nixpkgs
```
```sh
git checkout 4a6c1d765bd660f8379f961e641f5c9fccd312dc
```
Then I run the steps described in https://nixos.wiki/wiki/Install_NixOS_on_GCE inside Docker because I need linux amd64 image, but my machine is Mac OS M1.
```sh
docker run --rm -it --platform=linux/amd64 -v `pwd`:nixpkgs --workdir /nixpkgs nixpkgs/nix:latest bash
```
Now, set nix path to unstable to use google-cloud-sdk.
```sh
NIX_PATH=nixpkgs=channel:nixos-unstable
```
```sh
nix-shell -p 'google-cloud-sdk'
```
```sh
export NIX_CONFIG=$'system-features = benchmark big-parallel nixos-test uid-range kvm\\nfilter-syscalls = false\\nexperimental-features = nix-command flakes'
```
These options come from

- https://maulana.id/soft-dev/2023--08--22--00--running-nix-inside-docker-container-inside-apple-silicon/
- https://github.com/NixOS/nix/issues/5258
- https://github.com/nix-community/nixos-generators/issues/83

Now, make sure you unset nix path pointing to unstable to build os with expected version. If you forget doing, nix complains system.stateVersion not found and fallback to runtime version.

Then, I create a Google Storage bucket `BUCKET_NAME`
```sh
BUCKET_NAME=<BUCKET_NAME> nixpkgs/nixos/maintainers/scripts/gce/create-gce.sh
```
NOTE: If it failed to upload the artifacts for some reasons, copy the artifacts from the container to your local machine and upload tar.gz in the artifacts to GCS bucket and manually create disk image according to the instruction here https://cloud.google.com/compute/docs/import/import-existing-image.

Then, create a Google Compute Engine instance from the image.

After the instance starts running, connect to it via SSH.
```sh
gcloud compute ssh --zone "<ZONE>" "<INSTANCE_NAME>" --project "<PROJECT>"      
```
Now, I'm inside Compute Engine instance.
```sh
sudo -i
```
It results in the following error.
```sh
sudo: PAM account management error: User not known to the underlying authentication module
sudo: a password is required
```
