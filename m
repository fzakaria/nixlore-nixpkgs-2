From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.32.1 -> 0.33.0
Date: Sun, 30 Apr 2023 07:12:52 +0000
Message-ID: <229063.r1407064563@nixpkgs.nixlore.dev>
In-Reply-To: <229063@nixpkgs.nixlore.dev>
References: <229063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229063#pullrequestreview-1407064563
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I purposefully waited with updating to see if @r-ryantm is able to pick this up, as this is the first update after #225973.

Looks good at first glance.

Unfortunately, the version reporting is broken.

Previously:
```
❯ /nix/store/h156fszpgfyp2cr63v9biifnrjx7b1n2-grafana-agent-0.32.1/bin/grafana-agent -version
agent, version 0.32.1 (branch: v0.32.1, revision: v0.32.1)
  build user:       nix
  build date:       1980-01-01T00:00:00Z
  go version:       go1.19.8
  platform:         linux/amd64
```

Now:
```
❯ /nix/store/m0n664n7avh6k00lb9mpk43jkwwm2y9i-grafana-agent-0.33.0/bin/grafana-agent -version
agent, version  (branch: , revision: unknown)
  build user:       
  build date:       
  go version:       go1.19.8
  platform:         linux/amd64
  tags:             nonetwork,nodocker,promtail_journal_enabled
```
 
 But after looking a bit more into this, it turns out the same applies to the official binaries.
 Meaning, this isn't specific to nixpkgs, but rather an upstream issue.
 
 See
 - https://github.com/grafana/agent/issues/3645
 - https://github.com/grafana/agent/pull/3654
 
 I would suggest just throwing https://github.com/grafana/agent/commit/af3547a9ff4bbdc8119d7ad1d0b599be06a2213b in `patches = []`, if OP wasn't @r-ryantm.
 
 I don't have comitting rights, otherwise I would have probably force pushed to this PR, as I've seen it done in the past on other PRs.
  
 It's not critical, and the fix will be released next update.
 
 LGTM
 
 ---
 
 Full changelog: https://github.com/grafana/agent/blob/v0.33.0/CHANGELOG.md#v0330-2023-04-25
 
 Upgrade guide for static mode (the one we are using in `services.grafana-agent`): https://grafana.com/docs/agent/v0.33/static/upgrade-guide/

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
