From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is not serving files
Date: Sat, 06 Mar 2021 10:27:36 +0000
Message-ID: <115208.c791908700@nixpkgs.nixlore.dev>
In-Reply-To: <115208@nixpkgs.nixlore.dev>
References: <115208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115208#issuecomment-791908700
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Do you have older system generations still available that you could try? I currently see three possible causes: 1. a change in nixpkgs 2. a change in your configuration.nix or 3. something in the mutable files on your filesystem.

We know that it does not work with current nixpkgs and your current configuration. If you have old generations and it does not work there either, it would strongly point to something on your filesystem. If it does work with old generations, that means that (current nixpkgs + current configuration) is broken, but (old nixpkgs + old configuration) works.

The next step then would be to build your current configuration with old nixpkgs. Whether that fails or not would tell you if it's a change in nixpkgs or in your configuration is the problem. In either case we could narrow it down further (either by bisecting nixpkgs or by diffing your old and new systems to see the changes in the config).
