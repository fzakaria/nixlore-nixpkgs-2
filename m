From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cfdyndns timer does not start on 20.09
Date: Sun, 07 Mar 2021 19:20:33 +0000
Message-ID: <115336.c792336568@nixpkgs.nixlore.dev>
In-Reply-To: <115336@nixpkgs.nixlore.dev>
References: <115336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115336#issuecomment-792336568
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not misinterpreting [`systemd.timer (5)`](https://systemd.network/systemd.timer.html), `OnCalendar=` keys may only "define realtime (i.e. wallclock) timers with calendar event expressions". 5 minutes is a monotonic timer, which can't be used for `OnCalendar=`.

You might want to use a calendar event spec, with some `AccuracySec=`, and `RandomizedDelaySec=` to allow for some smearing.

```
❯ systemd-analyze calendar "*-*-* *:0/5:00" --iterations=3
  Original form: *-*-* *:0/5:00             
Normalized form: *-*-* *:00/5:00            
    Next elapse: Sun 2021-03-07 20:20:00 CET
       (in UTC): Sun 2021-03-07 19:20:00 UTC
       From now: 2min 0s left               
       Iter. #2: Sun 2021-03-07 20:25:00 CET
       (in UTC): Sun 2021-03-07 19:25:00 UTC
       From now: 7min left                  
       Iter. #3: Sun 2021-03-07 20:30:00 CET
       (in UTC): Sun 2021-03-07 19:30:00 UTC
       From now: 12min left    
```
