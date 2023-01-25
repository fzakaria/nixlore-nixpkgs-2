From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotnet license
Date: Wed, 25 Jan 2023 04:22:08 +0000
Message-ID: <169427.c1403079144@nixpkgs.nixlore.dev>
In-Reply-To: <169427@nixpkgs.nixlore.dev>
References: <169427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169427#issuecomment-1403079144
X-GitHub-Login: omajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks. I am involved with .NET development and I think I can clear some of this up.

When .NET (Core) was first started, the source was under some open source licenses (primarily MIT and Apache-2.0, but also a few others) but all the built binaries were all under a proprietary EULA.

We found that concerning and worked with Microsoft to try and resolve that.

This got addressed a few years ago, at least to a certain extent. Some builds of .NET contain bits that are not open source - for example, [the builds for Windows include  (proprietary) Windows-specific libraries](https://github.com/dotnet/core/blob/main/license-information-windows.md). Other builds, specially for Linux, are under an MIT license now.

In general, if you download a .NET SDK zip or tarball, it should include a `LICENSE` file and a `ThirdPartyNotices.txt`. Those should, combined, reflect the actual license.

The `LICENSE` file for the linux SDK tarballs, as far as I am aware, is not the proprietary EULA. The README in dotnet/installer seems wrong on that point. The `LICENSE` is just plain MIT. The `ThirdPartyNotices.txt` has a much longer list of copyright and license notices but all of them seem open source-ish and none of them are anywhere close to the proprietary EULA. Over in Fedora-land, we still have minor some issues with those license and are working with Microsoft to sort them out (eg, https://github.com/dotnet/runtime/issues/79231).
