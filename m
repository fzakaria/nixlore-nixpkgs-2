From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsm-client package: broken on 20.09 due to "patchelf: unsupported overlap of SHT_NOTE and PT_NOTE"
Date: Tue, 08 Dec 2020 09:54:16 +0000
Message-ID: <106257.c740514349@nixpkgs.nixlore.dev>
In-Reply-To: <106257@nixpkgs.nixlore.dev>
References: <106257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106257#issuecomment-740514349
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @florianjacob , thanks for your report and research!

The problem is a bug in patchelf.  There is already a patch in https://github.com/NixOS/patchelf/pull/230, however, it didn't reach nixpkgs releases yet.  Apparently this bug is rarely triggered.

I prepared a pull request for master here: https://github.com/NixOS/nixpkgs/pull/106340 .  It just adds the patch to nixpkgs build recipe for patchelf.  If the pull requests gets accepted, I will prepare a backporting pull request for release 20.09.

In the meantime, you can use the test recipe I attached to my pull request.  This recipe builds a patched patchelf, then uses it to build tsm-client.  I tested this successfully on unstable and 20.09  Maybe you can even assemble a package overlay to include this workaround script in your NixOS system configuration.
