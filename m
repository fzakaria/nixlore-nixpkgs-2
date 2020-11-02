From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Mon, 02 Nov 2020 14:14:35 +0000
Message-ID: <102457.c720497165@nixpkgs.nixlore.dev>
In-Reply-To: <102457@nixpkgs.nixlore.dev>
References: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457#issuecomment-720497165
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we can extend it a bit to explain what conditions trigger the use of a generated config?

The problem is that enabling a module and manually changing the configuration shouldn't be expected to work, at all.
I wouldn't mention the conditions because they may change again unexpectedly (or change to "always"); also doing so
would suggest something against the core idea of NixOS.

> I did not find any reference to the change in the release notes. Should I propose some addendum as a PR to warn other users?

Even if unintentionally, we broke compatibility, so a word of warning is necessary in my opinion. Please go on.

> Is there perhaps a feasible way to do that while retaining the generated config? For example like having the generated config dynamically include my other file?

I don't think so but it's certainly possible to add some code to the `preStart` to concatenate a file with the generated one before starting the service.

> I often find myself in the situation to need ad-hoc changes to the config to get some connectivity.

My solution is use wpa_cli: it can do anything the configuration file can but the settings are lost if you restart the daemon.
If I need to apply the same changes more than once, I put the commands into a text file and pipe it into wpa_cli:
```
echo '
add_network 8
set_network 8 ssid "..."
set_network 8 psk "..."
set_network 8 key_mgnt WPA-PSK
enable_network 8 
' > settings
wpa_cli -i wlan0 < settings
```
