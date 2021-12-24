From: "akaihola" <akaihola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DisplayLink prevents suspend
Date: Fri, 24 Dec 2021 10:35:36 +0000
Message-ID: <151706.c1000779147@nixpkgs.nixlore.dev>
In-Reply-To: <151706@nixpkgs.nixlore.dev>
References: <151706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151706#issuecomment-1000779147
X-GitHub-Login: akaihola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a [similar report](https://displaylink.org/forum/showthread.php?p=87137) on the DisplayLink forums, and it led me to believe my issue would be due to the same reason:

>No DL adpater is coonected to the system and I do sudo pm-hibernate. The hibernate command does not end, no hibernate occurs and Ubuntu is running.
>The pm-suspend.log shows as last line:
>
>    `Running hook /etc/pm/sleep.d/displaylink.sh hibernate hibernate:`
>
>My `displaylink.sh` looks:
>```bash
># ...
>#flush any bytes in pipe
>while read -n 1 -t 1 SUSPEND_RESULT < /usr/lib/displaylink/PmMessagesPort_out; do : ; done;
>
>#suspend DisplayLinkManager
>echo "S" > /usr/lib/displaylink/PmMessagesPort_in
>
>#wait until suspend of DisplayLinkManager finish
>read -n 1 -t 10 SUSPEND_RESULT < /usr/lib/displaylink/PmMessagesPort_out
># ...
>```
>It seems to me that the displaylink.sh is waiting for an DL driver status change, but DL driver is not aktiv because I has it not connected.
>I expect there is a missing check for DL driver active!!!!
