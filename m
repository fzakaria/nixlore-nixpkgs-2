From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] curl: update CVE patch hashes for extra digits added to index line
Date: Fri, 29 Jan 2021 21:56:12 +0000
Message-ID: <111206.c770071551@nixpkgs.nixlore.dev>
In-Reply-To: <111206@nixpkgs.nixlore.dev>
References: <111206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111206#issuecomment-770071551
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I've updated the pull request to actually include the patch. Unfortunately it seems this still results in a rebuild of curl as, at least, the ultimate store path for a file is different if you fetch it vs you directly reference it as a file path.

CCing @edolstra as this last bit seems a bit strange. I would have thought including a patch vs fetching it should not cause a rebuild as both would be the same fixed output. Fetching it vs referencing it ultimately gives two different paths, respectively
```
/nix/store/4psjdyqqf4wb4cv8ijds35cpqnmyjd5p-CVE-2020-8169.patch
/nix/store/f1wi4gqnkjxf0sfnc8k4fvgwrc4yir6g-CVE-2020-8169.patch
```
that are yet clearly the same file
```
diff -U2 \
  /nix/store/4psjdyqqf4wb4cv8ijds35cpqnmyjd5p-CVE-2020-8169.patch \
  /nix/store/f1wi4gqnkjxf0sfnc8k4fvgwrc4yir6g-CVE-2020-8169.patch \
&& echo the same
```
```
the same
```
