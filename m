From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 16:31:27 +0000
Message-ID: <116758.c802084915@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#issuecomment-802084915
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Meta question:** Since this derivation also requires a _maven repository fixed-output_, one cannot simply change the JRuby version if it includes a new dependency since the _outputHash_ will change, if they wanted to do so in their overlay.

Is there a better pattern here to make this more user-friendly in _nixpkgs_?

Another option, would be to make the JRuby derivation itself _fixed output_ so it can download from maven-central, however on cursory inspection it looks like Java is not natively build-reproducible unless more changes are made.

@headius might be worth making JRuby binary reproducible via https://maven.apache.org/guides/mini/guide-reproducible-builds.html
