From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: pin config file to known path
Date: Wed, 23 Mar 2022 10:45:15 +0000
Message-ID: <165326.rc833112958@nixpkgs.nixlore.dev>
In-Reply-To: <165326.rc832978664@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev> <165326.rc832978664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326#discussion_r833112958
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -211,7 +213,7 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig =
> -          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
> +          { ExecStart = "${pkgs.hostapd}/bin/hostapd /etc/hostapd/hostapd.conf";

> imagine a service that can optionally read the hostapd config file when it's present and act on its contents.

Currently, such a service would not even be possible to implement because the path to the generated config file is hidden in the `let` statement in the module. So the choice is between not being able to implement such a service at all, or with reproducibility bugs.

Also not all access to such a globally exposed file can be imagined via services that rely on being notified about changes. Other access can be done by one-off programs/scripts. For example, lets say you have a number of hosts where you want to get the wpa password from, if that host happens to run `hostapd`.

```sh
for host in hostA hostB hostC; do
   ssh $host grep wpa_passphrase= /etc/hostapd/hostapd.conf
done
```

Currently, such a simple script would not be possible without doing some weird parsing of the generated systemd service files.


I want to give some time for other opinions to be voiced and then I can close this PR.
