From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:05:44 +0000
Message-ID: <221075.c1467031371@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467031371
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might want to leave a note somewhere that this does not automatically work, and just enables `services.greetd.enable`. Does `services.greetd` config have some kind of assert to make sure `services.greetd.settings.default_session` exists? If not, you might want to add an assert here, with a message saying something like:
> You must set (for example)
> ```
> services.greetd.settings.default_session.command = lib.escapeShellArgs [
>   (lib.getExe config.programs.regreet.package)
> ];
> ```

Or otherwise, provide an RO option which contains the command-line determined by options of this module, or have it (optionally) directly set the command for `default_session`.

Several approaches may be appropriate, some probably more than others, but as it stands if someone tries to use this module (and they are new to this universe) they will have many questions.
