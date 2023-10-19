From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Thu, 19 Oct 2023 16:02:36 +0000
Message-ID: <255715.rc1365792825@nixpkgs.nixlore.dev>
In-Reply-To: <255715.rc1365682038@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.rc1365682038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1365792825
X-GitHub-Login: zakame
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

Won't this also lead to terrible performance for Shinobu?  Though I suppose this is more an upstream issue (would be nice to have this configurable somehow!)
