From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Sun, 31 Mar 2024 13:36:30 +0000
Message-ID: <211321.c2028743964@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-2028743964
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode I tried this [nixypanda@87c5aa9](https://github.com/nixypanda/nixpkgs/commit/87c5aa979c8a82fc462fabfdd225bb8c2df02696). I used this in my own dotfiles -> [nixypanda/dotfiles#13](https://github.com/nixypanda/dotfiles/pull/13).
> 
> This does build, however when I try to use it, it does not work.

Thanks for testing. The `-lc++abi` change is probably not needed anymore since https://github.com/NixOS/nixpkgs/pull/292043 was merged. Are you able to run the built debugger manually?

I suspect the issue is `debugserver`. This PR was making a change the wrapper to use the one from Xcode, but codelldb also ships its own that has the required entitlement and is notarized.
