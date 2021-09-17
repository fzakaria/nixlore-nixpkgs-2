From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper-timeline.timer not started after reboot
Date: Fri, 17 Sep 2021 11:19:56 +0000
Message-ID: <136570.c921717128@nixpkgs.nixlore.dev>
In-Reply-To: <136570@nixpkgs.nixlore.dev>
References: <136570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136570#issuecomment-921717128
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snapper-timeline.timer fails to restart after a system upgrade, but snapshotOnBoot works as expected.

systemctl status snapper-timeline.timer
```
● snapper-timeline.timer
     Loaded: bad-setting (Reason: Unit snapper-timeline.timer has a bad unit file setting.)
     Active: inactive (dead)
    Trigger: n/a
   Triggers: ● snapper-timeline.service
```

journalctl -u snapper-timeline.timer
```
-- Boot 1c4777349bbc4b23a375686271c143bb --
Sep 15 21:42:44 univac systemd[1]: Started Timeline of Snapper Snapshots.
Sep 17 04:45:13 univac systemd[1]: snapper-timeline.timer: Succeeded.
Sep 17 04:45:13 univac systemd[1]: Stopped Timeline of Snapper Snapshots.
```
snapper list
```
    # | Type   | Pre # | Date                             | User | Cleanup  | Description    | Userdata
------+--------+-------+----------------------------------+------+----------+----------------+---------
   0  | single |       |                                  | root |          | current        |         
   1  | single |       | Wed 09 Sep 2020 09:06:30 PM CEST | root |          |                |         
   2  | single |       | Wed 09 Sep 2020 09:16:15 PM CEST | root | timeline | timeline       |         
 509  | single |       | Thu 01 Oct 2020 12:00:03 AM CEST | root | timeline | timeline       |         
1122  | pre    |       | Mon 26 Oct 2020 12:38:03 PM CET  | root |          | before cleanup |         
1248  | single |       | Sun 01 Nov 2020 12:00:03 AM CET  | root | timeline | timeline       |         
1873  | single |       | Tue 01 Dec 2020 12:00:02 AM CET  | root | timeline | timeline       |         
2527  | single |       | Fri 01 Jan 2021 12:00:01 AM CET  | root | timeline | timeline       |         
2625  | single |       | Wed 03 Feb 2021 07:00:04 PM CET  | root | timeline | timeline       |         
3004  | single |       | Mon 01 Mar 2021 12:00:01 AM CET  | root | timeline | timeline       |         
3747  | single |       | Thu 01 Apr 2021 12:00:01 AM CEST | root | timeline | timeline       |         
4467  | single |       | Sat 01 May 2021 12:00:01 AM CEST | root | timeline | timeline       |         
5211  | single |       | Tue 01 Jun 2021 12:00:03 AM CEST | root | timeline | timeline       |         
5931  | single |       | Thu 01 Jul 2021 12:00:00 AM CEST | root | timeline | timeline       |         
6675  | single |       | Sun 01 Aug 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7035  | single |       | Mon 16 Aug 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7202  | single |       | Mon 23 Aug 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7327  | single |       | Mon 30 Aug 2021 05:00:01 AM CEST | root | timeline | timeline       |         
7370  | single |       | Wed 01 Sep 2021 12:00:01 AM CEST | root | timeline | timeline       |         
7481  | single |       | Mon 06 Sep 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7512  | single |       | Wed 08 Sep 2021 12:00:02 AM CEST | root | timeline | timeline       |         
7536  | single |       | Thu 09 Sep 2021 12:00:01 AM CEST | root | timeline | timeline       |         
7560  | single |       | Fri 10 Sep 2021 12:00:02 AM CEST | root | timeline | timeline       |         
7584  | single |       | Sat 11 Sep 2021 12:00:01 AM CEST | root | timeline | timeline       |         
7608  | single |       | Sun 12 Sep 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7632  | single |       | Mon 13 Sep 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7656  | single |       | Tue 14 Sep 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7680  | single |       | Wed 15 Sep 2021 12:00:01 AM CEST | root | timeline | timeline       |         
7685  | single |       | Wed 15 Sep 2021 09:31:23 PM CEST | root | number   | boot           |         
7686  | single |       | Wed 15 Sep 2021 09:42:53 PM CEST | root | number   | boot           |         
7689  | single |       | Thu 16 Sep 2021 12:00:00 AM CEST | root | timeline | timeline       |         
7706  | single |       | Thu 16 Sep 2021 05:00:01 PM CEST | root | timeline | timeline       |         
7707  | single |       | Thu 16 Sep 2021 06:00:01 PM CEST | root | timeline | timeline       |         
7708  | single |       | Thu 16 Sep 2021 07:00:01 PM CEST | root | timeline | timeline       |         
7709  | single |       | Thu 16 Sep 2021 08:00:02 PM CEST | root | timeline | timeline       |         
7710  | single |       | Thu 16 Sep 2021 09:00:00 PM CEST | root | timeline | timeline       |         
7711  | single |       | Thu 16 Sep 2021 10:00:00 PM CEST | root | timeline | timeline       |         
7712  | single |       | Thu 16 Sep 2021 11:00:00 PM CEST | root | timeline | timeline       |         
7713  | single |       | Fri 17 Sep 2021 12:00:01 AM CEST | root | timeline | timeline       |         
7714  | single |       | Fri 17 Sep 2021 01:00:01 AM CEST | root | timeline | timeline       |  
7715  | single |       | Fri 17 Sep 2021 02:00:01 AM CEST | root | timeline | timeline       |         
7716  | single |       | Fri 17 Sep 2021 03:00:01 AM CEST | root | timeline | timeline       |         
7717  | single |       | Fri 17 Sep 2021 04:00:01 AM CEST | root | timeline | timeline       |         
7718  | single |       | Fri 17 Sep 2021 04:49:38 AM CEST | root | number   | boot           | 
```
