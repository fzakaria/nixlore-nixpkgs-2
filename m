From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Sat, 20 Jun 2020 16:53:51 +0000
Message-ID: <91046.c647020027@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-647020027
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a fair point. Just to be sure I understand what you're suggesting: you'd rather like to delete a potential VM state during the machine startup instead of cleaning that as soon as we shutdown the machine?

That would be my personal preference.  Keep in mind that machine startup/shutdown does not always correspond exactly with script invocation/cleanup.  We can have additional `machine.shutdown()` and `machine.startup()` calls inside the `testScript`, and I'd definitely still like to retain state between reboots that take place _inside the script_.

The current PR does this properly by removing state in `clean_up()` set with `atexit.register`. If you switched to removing VM state during startup, you'd need to be sure it only happens during the first VM startup in the script.
