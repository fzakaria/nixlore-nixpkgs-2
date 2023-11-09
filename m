From: "vtechev" <vtechev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Thu, 09 Nov 2023 06:41:15 +0000
Message-ID: <236293.c1803247138@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1803247138
X-GitHub-Login: vtechev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mongodb takes around 80 minutes to build on my rather elderly server. If you want to save yourself some time, or if you, like me, wound up unable to roll back after taking drastic measures to make enough room for mongo to build, this is what worked for me: grab the most recent autobackup and save it off, set your unifi package to unifi7, your mongodbPackage to mongodb-4_4, and blow away /var/lib/unifi/data/db. After the app comes up you should be able to restore from the backup.

This was a rough one.
