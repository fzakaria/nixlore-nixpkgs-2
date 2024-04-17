From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Wed, 17 Apr 2024 20:25:16 +0000
Message-ID: <260094.c2062165123@nixpkgs.nixlore.dev>
In-Reply-To: <260094@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#issuecomment-2062165123
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm this fixes the perl configuration issue on aarch64-darwin. It fails later in the build process but I assume that's unrelated to this PR?
> 
> ```
> macvim-r178> xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
> ```

Yeah, that error is saying you need to have Xcode.app installed rather than using the CommandLineTools installation. The latter provides compiler support but does not provide everything that Xcode does, and MacVim is an Xcode project.

This error is the unfortunate consequence of the fact that MacVim is an impure derivation, relying on the user to have installed Xcode.app.
