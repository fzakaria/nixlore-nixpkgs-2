From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 23:40:44 +0000
Message-ID: <168745.c1107046110@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107046110
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I'm ready for this to be merged:

- I want to ensure that everything that is meant to support GPU still supports it. There are e.g. some suspicious new lines in the build log that probably ought be investigated: https://gist.github.com/SomeoneSerge/3b5d7e2e3af5318f4ef6a380f3ef5c35#file-pytorch-redist-log-diff-L160
- I maybe should rework magma too, otherwise between the PRs our pytorch will be including both distributions of cuda in the closure, which is not nice...
