From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Tue, 05 Jul 2022 23:41:26 +0000
Message-ID: <179963.rc914286197@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc913296415@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc913296415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r914286197
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/common.nix b/pkgs/development/tools/java/jprofiler/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = options.version;
> +
> +  meta = with lib; {
> +    description = "JProfiler's ${component} helps you resolve performance bottlenecks";
> +    longDescription = ''
> +      JProfiler's ${component} helps you resolve performance bottlenecks,
> +      pin down memory leaks and understand threading issues.
> +    '';

@azahi agent brings a very small (~7mb) set of libraries which can be used to add to existed application to allow remote profiling. From another hand the UI is full graphical application to use this agent.

The idea is:
 - install jprofiler (=UI) to developer machine;
 - install services with agent library;
 - connect from UI to agent by network when needed.
