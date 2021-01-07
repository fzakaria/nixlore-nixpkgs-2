From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 06:13:03 +0000
Message-ID: <108602.c755909511@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755909511
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it's pytestFlagsArray.
Can you add
```nix
pytestFlagsArray = [
    "--deselect=tests/application/test_requests.py::test_force_remove"
  ];
```
in zigpy-znp?
Explanation- it looks like the force-remove command isn't supported in znp devices so the test has been removed on the dev branch.
