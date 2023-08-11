From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift package error
Date: Fri, 11 Aug 2023 19:21:59 +0000
Message-ID: <243681.c1675260416@nixpkgs.nixlore.dev>
In-Reply-To: <243681@nixpkgs.nixlore.dev>
References: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681#issuecomment-1675260416
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm running into this too. Without looking into it too deeply, it seems like `pkgs.swift` is a lot more barebones on 23.05 than 22.11 and doesn't include a lot of the things that would normally be distributed in the toolchain (like the package manager in this case)?

For example, if you add `nixpkgs/23.05#swiftPackages.swiftpm` to your environment, `package` subcommand will run, but calling `swift build` will result in an error (`error: toolchain is invalid: could not find ar`).

Conversely, reverting to the swift found in 22.11 seems to restore all the missing functionality without the need of any additional packages.

Can @stephank or any of the other maintainers (@dtzWill @trepetti @dduan @Trundle) give information on what has changed with how swift is packaged in 22.11 vs. 23.05? Also, can you give simple instructions on what packages are required to get the complete toolchain as is typically bundled with swift (i.e. the commands that are visible when simply calling `swift`)?

Thanks,
smkuehnhold
