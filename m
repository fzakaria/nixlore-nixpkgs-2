From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 13:33:38 +0000
Message-ID: <113294.c779839768@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-779839768
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg Thanks a lot for taking a look at this.
I will try to see how much splitting into groups adds to the total size of the codebase. (I'll continue in this PR).

On a different note, I was checking yarn 2 today, and they are going in the direction of storing compressed binary inside a cache directory (that they encourage you to commit to git. The difference from committing /node_modules is from 1 G to 100 Mb). Not saying this is what we should do, just pointing out which direction js package management is going.

As an idea of how to potentially proceed.
Could the node-packages directory function a little bit like a nix store? Upon discovering a new dependency you add a directory with the name and a subdirectory with the version. I see in your current approach you store the sources in a json format, it would be a similar approach except it would be spread over several directories, so different packages could re-use dependencies.
I have to say my idea is a little naive and I feel like I am trying to re-invent yarn and npm. I wonder if there are ressources of the process they went through when iterating on their approach.
