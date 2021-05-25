From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Tue, 25 May 2021 11:45:33 +0000
Message-ID: <124210.rc638711454@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642422@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r638711454
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, userSupport ? true
> +, cgiSupport ? true
> +, dirIndexSupport ? true
> +, dynamicContentSupport ? true
> +, sslSupport ? true
> +, luaSupport ? true
> +, lua
> +, htpasswdSupport ? true

I feel like if these flags are there upstream, there's probably someone who uses them, especially as most of them are "opt-outs" rather than "opt-ins" - eg. lua support is enabled by default, but you can explicitly disable it. Especially in a web server, I can see why you'd would want to disable functionality that you're not using, and reduce its attack surface.

Is there a reason why you'd like to see them removed?
