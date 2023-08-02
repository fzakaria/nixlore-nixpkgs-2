From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-agent: ships without web ui
Date: Wed, 02 Aug 2023 09:12:47 +0000
Message-ID: <246742.c1661836156@nixpkgs.nixlore.dev>
In-Reply-To: <246742@nixpkgs.nixlore.dev>
References: <246742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246742#issuecomment-1661836156
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `web/ui` is what's building the frontend. Unfortunately, the web interface seems managed by yarn (and has a yarn.lock), so we'd need to first provide a `package-lock.json`.

I tried to have `npm` resolve the dependency, but it seems it's not able to:

```
npm ERR! code ERESOLVE
npm ERR! ERESOLVE unable to resolve dependency tree
npm ERR! 
npm ERR! While resolving: grafana-agent@undefined
npm ERR! Found: react@18.2.0
npm ERR! node_modules/react
npm ERR!   react@"^18.2.0" from the root project
npm ERR! 
npm ERR! Could not resolve dependency:
npm ERR! peer react@"^16.8.0 || ^17.0.0" from @grafana/ui@9.5.2
npm ERR! node_modules/@grafana/ui
npm ERR!   @grafana/ui@"^9.5.2" from the root project
npm ERR! 
npm ERR! Fix the upstream dependency conflict, or retry
npm ERR! this command with --force or --legacy-peer-deps
npm ERR! to accept an incorrect (and potentially broken) dependency resolution.
npm ERR! 
npm ERR! 
npm ERR! For a full report see:
npm ERR! /home/flokli/.npm/_logs/2023-08-02T09_11_41_196Z-eresolve-report.txt

npm ERR! A complete log of this run can be found in:
npm ERR!     /home/flokli/.npm/_logs/2023-08-02T09_11_41_196Z-debug-0.log
```
