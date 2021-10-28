From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Thu, 28 Oct 2021 11:56:29 +0000
Message-ID: <143345.c953774460@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#issuecomment-953774460
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other question I had was regarding the dependency on epmd.
I would like to add the explicit depedency in the module.
This means that next time you start the service, instead of trying to rely on the epmd started by plausible, it will rely on the global epmd. The problem with the epmd started by plausible is that when you restart the service, it becomes a zombie process.
Using the global epmd has one drawback though. For people already using the plausible service, they will have to kill the existing zombie epmd. It might be a little surprising. I'm thinking it's best to make this change when there aren't too many users yet. The other drawback is that the default epmd requires ipv6 enabled.
