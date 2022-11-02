From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 1.0.0 -> 1.1.0
Date: Wed, 02 Nov 2022 22:35:16 +0000
Message-ID: <191550.c1301443687@nixpkgs.nixlore.dev>
In-Reply-To: <191550@nixpkgs.nixlore.dev>
References: <191550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191550#issuecomment-1301443687
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for me works with:
> 
> ```
> environment.systemPackages = with pkgs; [
>   searx uwsgi
> ];
> ```

There is already a `environment.systemPackages = [ cfg.package ];` declaration in the module file, which means the only thing that should be used from your lines is `uwsgi` itself. It hints to me that there are some uwsgi paths that are not pointing to the nix-store, but I cannot find any.

Including `uwsgi` into systemPackages seems wrong to me.
