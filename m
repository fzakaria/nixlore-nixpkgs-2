From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetryPlugins.poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 17:59:30 +0000
Message-ID: <213914.c1414147185@nixpkgs.nixlore.dev>
In-Reply-To: <213914@nixpkgs.nixlore.dev>
References: <213914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213914#issuecomment-1414147185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put `poetry` in the plugin's `propagatedBuildInputs`. Moving to `buildInputs` fixes the issue.
Now it works flawlessly:
```
$ poetry audit -C pkgs/tools/filesystems/rmfuse
# poetry audit report
Loading...
Scanning 26 packages...

  • lxml       installed 4.9.0  affected <4.9.1  CVE CVE-2022-2309
  • pillow     installed 9.1.1  affected <9.2.0  CVE CVE-2022-45198
  • pillow     installed 9.1.1  affected <9.3.0  CVE CVE-2022-45199
  • reportlab  installed 3.6.9  affected >=0     CVE CVE-2020-28463

4 vulnerabilities found in 3 packages
```
