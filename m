From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix path to dmesg
Date: Wed, 04 Oct 2023 23:38:31 +0000
Message-ID: <258027.rc1346591272@nixpkgs.nixlore.dev>
In-Reply-To: <258027.rc1341652441@nixpkgs.nixlore.dev>
References: <258027@nixpkgs.nixlore.dev> <258027.rc1341652441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258027#discussion_r1346591272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/perf-dmesg-path.diff b/pkgs/os-specific/linux/kernel/perf/perf-dmesg-path.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- tools/perf/util/evsel.c
> ++++ tools/perf/util/evsel.c
> +@@ -3053,7 +3053,7 @@ int evsel__open_strerror(struct evsel *evsel, struct target *target,
> + 
> + 	return scnprintf(msg, size,
> + 	"The sys_perf_event_open() syscall returned with %d (%s) for event (%s).\n"
> +-	"/bin/dmesg | grep -i perf may provide additional information.\n",
> ++	"dmesg | grep -i perf may provide additional information.\n",

I am not sure if the kerne list likes my mail provider nor do I have the time to dig into how to setup git-mail or motivation to subscribe to a mailing list to send this biennial change.

I already asked a friend if they can upstream the first version of this patch and it took them way to long to send out the mail despite having it done before which definitely didn't spark motivation in me.
