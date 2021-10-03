From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Sun, 03 Oct 2021 09:08:01 +0000
Message-ID: <105049.c932893768@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-932893768
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed TZDIR is the issue by applying the following patch. I think my fix is wrong but I couldn't figure out where in systemd pid 1 I should set env vars so I did id in a function that I know will be called.

```
diff --git a/src/shared/calendarspec.c b/src/shared/calendarspec.c
index bf24d8d5bb..2ae788f21e 100644
--- a/src/shared/calendarspec.c
+++ b/src/shared/calendarspec.c
@@ -901,6 +901,8 @@ int calendar_spec_from_string(const char *p, CalendarSpec **spec) {
                 const char *e = NULL;
                 int j;

+		setenv("TZDIR", "/etc/zoneinfo", 1);
+
                 tzset();

                 /* Check if the local timezone was specified? */
```

without patch:

```
NEXT                        LEFT       LAST PASSED UNIT                         ACTIVATES
Sun 2021-10-03 09:18:23 UTC 14min left n/a  n/a    systemd-tmpfiles-clean.timer systemd-tmpfiles-clean.service
Mon 2021-10-04 09:00:00 UTC 23h left   n/a  n/a    oncalendar-test.timer        oncalendar-test.service
```


with patch:


```
NEXT                        LEFT          LAST PASSED UNIT                         ACTIVATES
Sun 2021-10-03 09:18:48 UTC 14min left    n/a  n/a    systemd-tmpfiles-clean.timer systemd-tmpfiles-clean.service
Sun 2021-10-03 13:00:00 UTC 3h 56min left n/a  n/a    oncalendar-test.timer        oncalendar-test.service
```

unit used:

```
    systemd.services.oncalendar-test = {
      description = "xx";
      serviceConfig.Type = "oneshot";
      wantedBy = [ "default.target" ];
      startAt = "09:00 America/New_York";
      script = "touch $HOME/xx";
    };```
