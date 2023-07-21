From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-notify_push fails to start
Date: Fri, 21 Jul 2023 20:10:12 +0000
Message-ID: <244712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244712
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I enabled `nextcloud-notify_push` through the following configuration:
```nix
notify_push = {
  enable = true;
  # Allow using the push service without hard-coding my IP in the configuration
  bendDomainToLocalhost = true;
};
```
When I switch my configuration, I get the following error from `nextcloud-notify_push` which fails to start:

Logs
```
Jul 19 08:29:11 porthos systemd[1]: Starting Push daemon for Nextcloud clients...
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: ✓ redis is configured
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: 🗴 using unencrypted http for push server is strongly discouraged
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: ✓ push server is receiving redis messages
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: ✓ push server can load mount info from database
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: ✓ push server can connect to the Nextcloud server
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: ✓ push server is a trusted proxy
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: 🗴 failed to get binary version: Client error: `POST <nextcloud-url>/push/test/version` resulted in a `405 Method Not Allowed` response:
Jul 19 08:29:12 porthos nextcloud-notify_push-post-start[868633]: HTTP method not allowed
Jul 19 08:29:12 porthos systemd[1]: nextcloud-notify_push.service: Control process exited, code=exited, status=1/FAILURE
Jul 19 08:29:12 porthos systemd[1]: nextcloud-notify_push.service: Failed with result 'exit-code'.
Jul 19 08:29:12 porthos systemd[1]: Failed to start Push daemon for Nextcloud clients.
Jul 19 08:29:12 porthos systemd[1]: nextcloud-notify_push.service: Consumed 715ms CPU time, received 20.0K IP traffic, sent 6.9K IP traffic.
Jul 19 08:29:17 porthos systemd[1]: nextcloud-notify_push.service: Scheduled restart job, restart counter is at 11602.
Jul 19 08:29:17 porthos systemd[1]: Stopped Push daemon for Nextcloud clients.
Jul 19 08:29:17 porthos systemd[1]: nextcloud-notify_push.service: Consumed 715ms CPU time, received 20.0K IP traffic, sent 6.9K IP traffic.
Jul 19 08:29:17 porthos systemd[1]: Starting Push daemon for Nextcloud clients...
Jul 19 08:29:18 porthos nextcloud-notify_push-post-start[8
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the service.
2.Switch configuration.
3. Observe the failure

[Here](https://git.belanyi.fr/ambroisie/nix-config/src/branch/main/modules/services/nextcloud/default.nix) is my full configuration.

### Expected behavior
I would expect the service to Just Work :tm:.

### Additional context
I wonderer if it was an issue of `nginx` having access to the socket. But changing `serviceConfig.Group` to `nginx` did not solve the issue.

### Notify maintainers

@ajs124, @SuperSandro2000, @tensor5 (pinged all non-trivial committers on the file, since `meta.maintainers` is empty...).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244712
