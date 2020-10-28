From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken pipe error on docker layer creation
Date: Wed, 28 Oct 2020 17:52:17 +0000
Message-ID: <101403.c718105275@nixpkgs.nixlore.dev>
In-Reply-To: <101403@nixpkgs.nixlore.dev>
References: <101403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101403#issuecomment-718105275
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Could you share a minimal example? Another way to solve it would be to figure out why we're getting `SIGPIPE`, and fix that issue instead.
> 
> Likely a command fails and the pipe is closed prematurely.

In fact both commands are working as expected because when run sequentially they finished properly.
The issue is in the timing here. It seems that on my servers, tarsum finishes before tar and thus broke the pipe. This is probably due to a delay while tar is syncing the file on the file system (which is a VM and might be slow...).

An interesting post which explains that well: https://stackoverflow.com/a/38549483/2165830

Maybe a better solution would be to ignore the broken pipe using the `tee` option `-p` as mentioned in that post.
I'll try that and change the PR if it works.
