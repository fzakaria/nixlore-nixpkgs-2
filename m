From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 10 Mar 2022 03:21:07 +0000
Message-ID: <163082.rc823300434@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r823300434
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
> @@ -0,0 +1,91 @@
> [...]
> +in {
> +  options.services.zeyple = {
> +    enable = mkEnableOption "Zeyple, an utility program to automatically encrypt outgoing emails with GPG";
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "zeyple";
> +      description = "User to run Zeyple as.";

See explanation below.
```suggestion
      description = ''
        User to run Zeyple as.
        
        <note><para>
          If left as the default value this user will automatically be created
          on system activation, otherwise the sysadmin is responsible for
          ensuring the user exists.
        </para></note>
      '';
```
