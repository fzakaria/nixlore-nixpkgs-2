From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Fri, 25 Mar 2022 09:16:02 +0000
Message-ID: <165636.c1078812004@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078812004
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`VK_ICD_FILENAMES` would have to be defined for every program you want to run with the newer driver, yes. You could set it in your .profile or `environment.variables`, but there can be situations where something indiscriminately clears its environment.

The `hardware.opengl.package{, 32}` solution involves either overriding the mesa package or defining a completely custom package in an overlay. The override can be done "in place" as shown in [this comment](https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078591619) so that is probably the "simplest" option here.
