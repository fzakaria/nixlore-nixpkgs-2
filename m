From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Tue, 08 Feb 2022 13:20:23 +0000
Message-ID: <155108.c1032601557@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1032601557
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000, thanks for the review. I merged your changes and squashed the commits.

Regarding your note about `fetchFromGitHub`: I confirm that using `fetchFromGitHub` doesn't retrieve the documentation due to the file https://github.com/Xyce/Xyce/blob/master/doc/.gitattributes, see also https://groups.google.com/g/xyce-users/c/MxeViRo8CT4. However, it works for the regression tests and so I changed that.
I was surprised in doing this change to find out that the permission of files are different and this caused some failures. To fix those I slightly modified the `postPatch` phase to restore necessary permissions.
