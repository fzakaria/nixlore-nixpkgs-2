From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Tue, 05 Oct 2021 07:17:15 +0000
Message-ID: <102397.c934134385@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-934134385
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A systemd section in the nixos manual might be worth it? If that's too high
of a bar we could create a nixos.wiki page

On Tue, 5 Oct 2021, 06:49 Raphael Megzari, ***@***.***> wrote:

> Systemd update to 249.4 just landed on unstable.
> There are a couple of gotchas with using LoadCredentials but my simple
> testing reveal it to work well.
>
> The gotchas are
>
>    - credentials are not available in ExecPreStart
>    - if used inside ExecStart the environment variable
>    $CREDENTIALS_DIRECTORY should be used between {} like
>    ${CREDENTIALS_DIRECTORY}/my_credential. Since in systemd unlike in
>    bash / is not a variable separator.
>
> I was thinking of writing some documentation for it, but I don't know at
> all where it would belong. If people know, I'm interested.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-934058335>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIZUASFLEOA3RH4WFPDUFJ7UFANCNFSM4TGZHCAQ>
> .
>
