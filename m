From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable broke after upgrade recently
Date: Wed, 06 Jul 2022 07:39:50 +0000
Message-ID: <139532.c1175889116@nixpkgs.nixlore.dev>
In-Reply-To: <139532@nixpkgs.nixlore.dev>
References: <139532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139532#issuecomment-1175889116
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such functionality would have to take priority over the working directory and therefore break "gitops" style deployments.
Even if it is "optional" because you'd have to create the dotfile, it would still break when you try to use a gitops style deployment later. The resulting behavior would be confusing or perhaps even dangerous when scripts are involved. You won't be able to switch between old and new style deployments easily because of the dotfile.

If I may generalize, such global and implicit behavior is confusing and atypical for an ecosystem that promotes hermeticity, reproducibility, etc. NixOps shouldn't have behaved like this in the first place, but it is a tool that was first created in a different era.
