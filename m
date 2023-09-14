From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: false-positive warning about provisioning with secureJsonData
Date: Thu, 14 Sep 2023 18:15:07 +0000
Message-ID: <253190.c1719925101@nixpkgs.nixlore.dev>
In-Reply-To: <253190@nixpkgs.nixlore.dev>
References: <253190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253190#issuecomment-1719925101
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner If I understand it correctly, X-Scope-OrgID causes a warning because it's defined via secureJsonData even though it shouldn't, correct?

> The value of that header in a Grafana data source is fixed, and not sensitive, yet resides in secureJsonData due to the required header value encoding scheme.

Just checked on of the Grafana deployments I have lying around and apparently it's there in `jsonData` rather than `secureJsonData`. If I understand you correctly, you claim that this is not possible, in your case at least.

Can you please clarify why that's the case? I have a feeling that I'm not entirely understanding your issue there.

Right now it'd seem to me that adding that declaration to `jsonData` would solve the issue entirely.
