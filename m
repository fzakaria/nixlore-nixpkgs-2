From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi-poller: add unifi-poller service
Date: Sun, 23 Aug 2020 20:59:52 +0000
Message-ID: <95994.rc475266751@nixpkgs.nixlore.dev>
In-Reply-To: <95994.rc475230734@nixpkgs.nixlore.dev>
References: <95994@nixpkgs.nixlore.dev> <95994.rc475230734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95994#discussion_r475266751
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,128 @@
> [...]
> +        example = "https://127.0.0.1:8443";
> +      };
> +      username = mkOption {
> +        type = types.str;
> +        description = "Username used to access the unifi controller. The user needs read access.";
> +        example = "unifipoller";
> +      };
> +      passwordFile = mkOption {

Ideally using [LoadCredential](https://github.com/systemd/systemd/pull/16568). Until that lands in NixOS the better option would be a script in `ExecStart` which is executed as `root` and copies `passwordFile` into the private ~~`WorkingDirectory`~~`StateDirectory` (or such) folder so the `DynamicUser` service could read it (but no one else). As a last resort you could avoid `DynamicUser`... but then you are foregoing certain security features in favour of a secure `passwordFile` option which is not ideal.
