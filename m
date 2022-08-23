From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 23 Aug 2022 15:26:20 +0000
Message-ID: <186917.r1082389046@nixpkgs.nixlore.dev>
In-Reply-To: <186917@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#pullrequestreview-1082389046
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I successfully did a test deployment of this module as a transcription service for the Jigasi component of Jitsi Meet! Everything went smoothly on the Vosk side of this deployment so I don't have any changes to suggest here based on that test. The resulting transcription output of a Jitsi Meet conference is kind of buggy, but this is consistent with an existing upstream issue so doesn't seem related to this package/module: https://github.com/alphacep/vosk-server/issues/89

One thing to note for anyone else trying to deploy this is that it uses a lot of memory. I had problem from hitting memory limits on an 8GB VM and had to redeploy on a 16GB one. Looking at performance graphs, it seems to be using max of nearly 10GB for the first ~5mins after the initial deployment (the starting of the vosk service) and then it drops down to a persistent usage of closer to 9GB. If we add higher level documentation of how to use this service with Jigasi and Jitsi Meet then I think it will be worth mentioning this memory usage, but I don't see a requirement for it in this PR.

Reviewed-by: cleeyv <cleeyv@users.noreply.github.com>
