From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow linking Nginx modules dynamically
Date: Thu, 12 Oct 2023 16:22:38 +0000
Message-ID: <258260.c1759951513@nixpkgs.nixlore.dev>
In-Reply-To: <258260@nixpkgs.nixlore.dev>
References: <258260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258260#issuecomment-1759951513
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uhh.

I did create a patch that allows dynamic linking. The problem is Nginx modules themselves.

https://github.com/opentracing-contrib/nginx-opentracing is a bit old: OpenTracing was merged into OpenTelemetry last year.
https://github.com/nginxinc/nginx-otel is seemingly packaged in a legacy way, so it requires the `--with-contrib` flag which I'm too scared to touch as no module in Nixpkgs is packaged like that.
https://github.com/open-telemetry/opentelemetry-cpp-contrib/tree/main/instrumentation/nginx is... tolerable, but it needs to be built with `opentracing-cpp` which we don't have packaged, and requires and esoteric build flag too.

If anyone is interested in the dynamic linking itself, I'm happy to submit a PR, but my main motivation for getting Opentelemetry thing to completion (which drove me to create this issue) basically vanished lol. Will try to get into Caddy I guess.
