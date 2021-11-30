From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Tue, 30 Nov 2021 08:18:33 +0000
Message-ID: <147248.rc759027972@nixpkgs.nixlore.dev>
In-Reply-To: <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev> <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#discussion_r759027972
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -130,6 +141,26 @@ in {
> [...]
> +          Its value is the absolute path and must be readable by netdata.
> +          Cannot be combined with configText.
> +        '';
> +        example = literalExpression ''
> +          "health_alarm_notify.conf" = pkgs.writeText "health_alarm_notify.conf" '''
> +            sendmail="/path/to/sendmail"
> +          ''';
> +          "health.d" = "/run/secrets/netdata/health.d";

Example will not work correctly. The folder `health.d` is created inside a subfolder `health.d`
Result:
```
l /nix/store/w3kv04ycchzz3r03ws1daf8knpfnca0n-netdata-config-d | grep health
lrwxrwxrwx    1 root root     68 янв  1  1970 health_alarm_notify.conf -> /nix/store/54m6scjd3hf1hqpcdym6fww8k6126g96-health_alarm_notify.conf
dr-xr-xr-x    2 root root   4,0K янв  1  1970 health.d
-r--r--r--    1 root root     57 янв  1  1970 health_email_recipients.conf

l /nix/store/w3kv04ycchzz3r03ws1daf8knpfnca0n-netdata-config-d/health.d | grep health
lrwxrwxrwx 1 root root   29 янв  1  1970 health.d -> /run/secrets/netdata/health.d
```
The intended result:
```
l /nix/store/5162yws7lnl3f9nsw5h9ixgafhr764zc-netdata-config-d | grep health
lrwxrwxrwx    1 root root     68 янв  1  1970 health_alarm_notify.conf -> /nix/store/54m6scjd3hf1hqpcdym6fww8k6126g96-health_alarm_notify.conf
lrwxrwxrwx    1 root root     29 янв  1  1970 health.d -> /run/secrets/netdata/health.d
-r--r--r--    1 root root     57 янв  1  1970 health_email_recipients.conf

```
