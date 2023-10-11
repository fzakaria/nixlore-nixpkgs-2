From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Wed, 11 Oct 2023 08:45:27 +0000
Message-ID: <259435.c1757162261@nixpkgs.nixlore.dev>
In-Reply-To: <259435@nixpkgs.nixlore.dev>
References: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435#issuecomment-1757162261
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue as reported (file ownership is wrong) can be closed as that is expected behaviour, right?

> What I actually want to do is to give alertmanager access to an agenix secret that contains the smtp password - the /etc file was just because if I posted about agenix one could thing it’s an agenix issue (I surely did at first).

The ugly way to do this:

1. use LoadCredentials on the systemd unit to bring in the agenix secret (that part is not ugly)
2. define your authentication config with placeholders: `smtp_auth_password = ***@***.***_AUTH_PASSWORD@";'
3. run an execstartpre script that replaces the placeholders with the secrets that LoadCredentials make avaiable
