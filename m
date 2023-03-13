From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:16:26 +0000
Message-ID: <221075.c1467044521@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467044521
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You must set (for example)
> 
> ```
> services.greetd.settings.default_session.command = lib.escapeShellArgs [
>   (lib.getExe config.programs.regreet.package)
> ];
> ```

That would work if it was a standalone program capable of displaying itself. But it is just a GTK program that can run as an X window or a wayland layer shell. So there would need to be a way to either specify which WM/compositor to run regreet with (at which point why not just instruct the user to write the default_command themselves?), or use a default which is known to work everywhere, and is small (maybe weston or cage).

Opinions on this are welcome.
