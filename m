From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Wed, 02 Sep 2020 10:29:50 +0000
Message-ID: <91046.c685579408@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-685579408
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, a piece of software logging "delete the VM state directory" (ie, in the imperative case) makes me consider whether *I*—the human—am supposed to delete the directory, and definitely confused me for a bit given that the software certainly didn't seem to be deleting the directory itself. It probably should log "_deleted_ the VM state directory", but only after it has actually successfully done so.
We should probably mention "if you want to keep VM state, pass `--keep-vm-state`", perhaps logging that anytime the flag _isn't_ set, so that it's mentioned on the first run, and users can avoid losing state they intend to retain on the second run.
