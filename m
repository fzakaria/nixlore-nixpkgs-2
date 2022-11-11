From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv fails with main: execvp(*argv, argv): No such file or directory
Date: Fri, 11 Nov 2022 22:21:41 +0000
Message-ID: <200721.c1312235395@nixpkgs.nixlore.dev>
In-Reply-To: <200721@nixpkgs.nixlore.dev>
References: <200721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200721#issuecomment-1312235395
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yanalunaterra After checking chrootenv's source code I realized the cause was that I had mounted something on `/host`. Maybe chrootenv could create some flag file to make the detection a little more resilient? The current error message is a little cryptic to debug.
