From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Sun, 24 Mar 2024 17:37:12 +0000
Message-ID: <243023.c2016881443@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-2016881443
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i was wondering if including a `preInstall` would also be possible here, it seems like both pre- and post-processing text built by this would be useful

@ldub You're right that pre- and post-pahases are expected to appear in pairs. Even if nothing has been created before installation, `preInstall` could still be used to set variables or settings.

> in my case, it would be useful to put the text processing (argbash stuff) in preInstall and change writeShellApplication's modifications (below) to postInstall
> 
> ```
>       text = ''
>         #!${runtimeShell}
>         set -o errexit
>         set -o nounset
>         set -o pipefail
>       '' + lib.optionalString (runtimeInputs != [ ]) ''
> 
>         export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
>       '' + ''
> 
>         ${text}
>       '';
> ```
> 
> that way argbash is execute on the raw input, and the modifications to set the shell and shell options are prepended after the argbash stuff is done

That sounds like a valid use case. I'll add preInstall also.
