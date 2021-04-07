From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 07 Apr 2021 13:08:26 +0000
Message-ID: <118018.c814899124@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-814899124
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase and add a test to confirm that ownership is preserved? I think you need to add fakeroot to the `tar -x` invocation as well, because otherwise the original ownership info isn't recorded. I don't know if it's ok to invoke fakeroot twice. If not, a large portion of the script needs to be in fakeroot. The test will point this out.
