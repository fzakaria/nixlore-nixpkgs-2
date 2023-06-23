From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Fri, 23 Jun 2023 14:14:53 +0000
Message-ID: <239371.c1604346248@nixpkgs.nixlore.dev>
In-Reply-To: <239371@nixpkgs.nixlore.dev>
References: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371#issuecomment-1604346248
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to clarify, the paths are hardcoded in that patch because what they are should not matter iirc. It basically pretends xcode is available so node-gyp is happy and thinks it has SDK and CLT available, but it should not actually be using those values anywhere when you try to build for real

But clearly that assumption is wrong then if it's somehow leaking in for you and your build
