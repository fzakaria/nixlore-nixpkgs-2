From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 01:59:32 +0000
Message-ID: <149102.rc764493745@nixpkgs.nixlore.dev>
In-Reply-To: <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r764493745
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,143 @@
> [...]
> +{
> +  options.services.dave = {
> +    enable = mkEnableOption "dave WebDAV server";
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "dave-webdav";
> +      description = "User account under which dave runs.";

```suggestion
      description = ''
      User account under which dave runs.

      <note><para>
        If left as the default value this user will automatically be created
        on system activation, otherwise you are responsible for
        ensuring the user exists before the dave service starts.
      </para></note>
      '';
```
