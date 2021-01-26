From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 11:43:15 +0000
Message-ID: <98209.c767488878@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767488878
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that makes sense, I would suggest adding it in the agda namespace instead of top level, as it's not intended for anyone to use. You probably need to include a removeAttrs to make sure it doesn't try to include itself in it's build.

I believe if this is added to passthru.tests in the agda builder, then it will be automatically built on every agda pr
