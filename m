From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Tue, 19 Jul 2022 16:51:35 +0000
Message-ID: <181900.rc924743207@nixpkgs.nixlore.dev>
In-Reply-To: <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev> <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#discussion_r924743207
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
> @@ -1,26 +1,31 @@
> [...]
> -  postFixup = ''
> -    wrapProgram $out/bin/ix --prefix PATH : "${lib.makeBinPath [ curl ]}"
> +    runHook postInstall
>    '';
>  
> +  solutions.default = {
> +    scripts = [ "bin/ix" ];
> +    interpreter = runtimeShell;

I guess there's an open question (from my perspective, at least) about whether `runtimeShell` or `bash` is appropriate when the source specifies bash as its shell. 

I pulled on this thread a little a while back and IIRC I had trouble finding a clear normative statements about `runtimeShell`. I'll try to remember to look tonight for where this came up before, in case I left any breadcrumbs in that comment.
