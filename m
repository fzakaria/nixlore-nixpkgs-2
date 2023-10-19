From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Thu, 19 Oct 2023 14:50:39 +0000
Message-ID: <255715.rc1365682038@nixpkgs.nixlore.dev>
In-Reply-To: <255715.r1687941631@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.r1687941631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1365682038
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lanraragi/cpucount.patch b/pkgs/servers/lanraragi/cpucount.patch
> @@ -0,0 +1,67 @@
> [...]
> + use Mojo::JSON qw(to_json);
> + 
> +@@ -147,7 +146,7 @@ sub update_filemap {
> +     $redis->quit();
> + 
> +     # Now that we have all new files, process them...with multithreading!
> +-    my $numCpus = Sys::CpuAffinity::getNumCpus();
> ++    my $numCpus = 1;

> Now that we have all new files, process them...<ins>**without**</ins> multithreading!

I see you've given an explanation of all the patches in the PR description, but I really think this one in particular could have a better name or an inline comment if it's here to stay in the long term.
