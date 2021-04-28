From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Wed, 28 Apr 2021 03:40:47 +0000
Message-ID: <119038.c828118430@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#issuecomment-828118430
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK the problem is as follows.

Bisq distributions come with snapshots of its various databases. These files are included in the p2p.jar file. The files were once included in the Git repo, but as they continued to grow in size, they were later excluded and replaced with providing the files using Git LFS. There's a documented process for producing the files using a Bisq client that's synchronized. Importantly, Bisq will not run without these files.

This creates a problem for this package because there's no place to download these files in a reproducible way; Actually, using a hack there is a way. Below are a few options I've been pondering:

 1. Have the package maintainers provide online reproducible storage for the data files. Obviously this is my least favorite idea.
 2. Move the responsibility to users by having the launcher obtain the data files (somehow) and inserting them into p2p.jar, prior to launching Bisq. Or, have a script which users can run at their leisure, but this can have unintended consequences, such as the data becoming older than what the client expects. Either option would impact the UX. 
 3. Use the upstream .dep distribution instead of compiling from source.
 4. A hybrid; Continue to build from source, but use the corresponding .dep distribution as a source for the data files by extracting them from p2p.jar. This would effectively use an existing reproducible store to obtain the data files. It's a hack, sure, but it should work.

 Which option do you think is best?
