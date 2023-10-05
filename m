From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix path to dmesg
Date: Thu, 05 Oct 2023 09:57:49 +0000
Message-ID: <258027.rc1347147023@nixpkgs.nixlore.dev>
In-Reply-To: <258027.rc1341652441@nixpkgs.nixlore.dev>
References: <258027@nixpkgs.nixlore.dev> <258027.rc1341652441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258027#discussion_r1347147023
X-GitHub-Login: Ma27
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

fwiw for small providers (e.g. my personal mailserver) mails get usually graylisted when sent to lore.kernel.org and as a result it'll take about 30mins until it's there, so you need a bit of patience at least.

If noone else steps up, I can also try to upstream it (last time I threw a patch there was not so long ago), but first things first, let's get this into nixpkgs. For that, would you mind applying your suggestion? Then we'd have the version we'd also intend to upstream in here which means that (1) anybody can theoretically upstream it easily and (2) as soon as it's upstreamed, we'll get a clearer "reversed patch" error from patch rather than a "patch does not apply" error which makes it clear that it's sufficient to just drop the patch from our package definition.
