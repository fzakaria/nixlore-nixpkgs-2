From: "sammypanda" <sammypanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris wines can't open browser links with KIO Client
Date: Wed, 27 Mar 2024 01:27:30 +0000
Message-ID: <235995.c2021756532@nixpkgs.nixlore.dev>
In-Reply-To: <235995@nixpkgs.nixlore.dev>
References: <235995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235995#issuecomment-2021756532
X-GitHub-Login: sammypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was suffering from the same problem with Brave and took me ages to figure this one out but there is a workaround - the problem is caused by perms on the .dekstop file. TLDR: copy your desktop file to `~/.local/share/applications`, this should have the right perms and the URLs will start to work
> 
> Long explanation - I noticed that Firefox worked, but Brave did not. Looking at `journalctl -f` I saw errors about permissions ![logs](https://private-user-images.githubusercontent.com/1428917/298195033-7cea0a46-f644-41ac-b589-2c368ffbc2d2.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTE1MDMwMTQsIm5iZiI6MTcxMTUwMjcxNCwicGF0aCI6Ii8xNDI4OTE3LzI5ODE5NTAzMy03Y2VhMGE0Ni1mNjQ0LTQxYWMtYjU4OS0yYzM2OGZmYmMyZDIucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDMyNyUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDAzMjdUMDEyNTE0WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ZmI3ZTA1OWQ4MTk2OTZmZTRmY2Y0NTI1ZWNlZWE1M2U4NzQ5MTM1OTgzMzc1NTk5ZTdiYzBlNGZmZTFiMGU5MCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.6gFj8e_uFs9UwaPLIhRWlpJeghrny97mceMPF71J81A) Depending on if Brave is installed for user or system wide, the location will differ. Find the location, follow the symlink and find the desktop files in the nix store I compared Firefox and Brave desktop files to see that they indeed had different perms ![firefox](https://private-user-images.githubusercontent.com/1428917/298195117-56d57742-e0c2-434f-99f5-6acbb7e43f7b.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTE1MDMwMTQsIm5iZiI6MTcxMTUwMjcxNCwicGF0aCI6Ii8xNDI4OTE3LzI5ODE5NTExNy01NmQ1Nzc0Mi1lMGMyLTQzNGYtOTlmNS02YWNiYjdlNDNmN2IucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDMyNyUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDAzMjdUMDEyNTE0WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ZjQ3MjczOWY4ODBlZjk1Mzk0Y2QxYmEzMTRhZTU3Nzc4ZWZhNzA0ZmNlYjIyMzhkOTgyMzU5MjBiY2MwMDJiNyZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.4zMxGVfQQzDzcnsdwNxz0GxCRO3_8Q3xO5H2FMB3q8s) ![brave](https://private-user-images.githubusercontent.com/1428917/298195131-a935fd8e-0b3f-4c87-9df8-32fb0774955d.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTE1MDMwMTQsIm5iZiI6MTcxMTUwMjcxNCwicGF0aCI6Ii8xNDI4OTE3LzI5ODE5NTEzMS1hOTM1ZmQ4ZS0wYjNmLTRjODctOWRmOC0zMmZiMDc3NDk1NWQucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDMyNyUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDAzMjdUMDEyNTE0WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9MGQzM2E3MmUwN2ZmMjhkMzFhYTJhZjlmY2I1YWUwODgxY2FhZjk0OWJmMTNhOTczMGZlNThhZTNiNzFmYzZkZiZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.G4aCym04gsdXwzFnL2KySDgGYLkVrlWbMykofRemFrQ) you can now copy your Brave/Vivaldi desktop file to your home, adjust perms as necessary (I didn't need to) and fingers crossed it works!

This is such a great idea @tomsjansons! I chose to try it like this, it also worked:

```bash
ln -s /run/current-system/sw/share/applications/* ~/.local/share/applications/
```

```bash
chown -hR [user]:users ~/.local/share/applications/*
```
