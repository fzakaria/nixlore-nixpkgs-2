From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 16:40:44 +0000
Message-ID: <134618.rc716069204@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716069204
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -155,6 +176,19 @@ in {
> [...]
> +        default = null;
> +        description = ''
> +          Environment file (see <literal>systemd.exec(5)</literal>
> +          "EnvironmentFile=" section for the syntax) to define variables for
> +          the wireless configuration.
> +          This option can be used to safely include secrets (PSKs, passwords,
> +          etc.) in the <option>networking.wireless.networks</option> option via
> +          environment variables.

```suggestion
          environment variables, with a <literal>@PASSWORD@</literal> as a value
          for <literal>psk</literal> or <literal>pskRaw</literal>.
```
