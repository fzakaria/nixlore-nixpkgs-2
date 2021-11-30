From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: lifeograph
Date: Tue, 30 Nov 2021 00:56:12 +0000
Message-ID: <147943.c982179564@nixpkgs.nixlore.dev>
In-Reply-To: <147943@nixpkgs.nixlore.dev>
References: <147943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147943#issuecomment-982179564
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be sure, is this working or are there any errors with it?

**EDIT**: Nevermind, just saw it. It builds fine, just need some fixes before going into a PR:

- Avoid using `stdenv.lib`. Import `lib` instead and use it on the meta.
- The `patches` line is not needed.
- The license must be `gpl3Only` or `gpl3Plus`.
- Are you definitely sure it builds for all platforms?
- You might need to edit the generated `$out/share/applications/net.sourceforge.Lifeograph.desktop` file, specially on the `Exec` parts where you need to point to the application path (`$out/bin`)

When you get that done, then follow the contributing instructions on the Nixpkgs manual, throw the PR and someone will check it for you.
