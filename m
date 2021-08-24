From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Tue, 24 Aug 2021 15:03:13 +0000
Message-ID: <135544.c904722407@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-904722407
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Maximilian @Ma27,

thank you for your quick reply

> Have you checked whether the previous upgrades were all successful? (You may be able to do that now by looking at the logs of `nextcloud-setup.service`).

good question, thanks!

```
Jul 06 19:27:22 SWcloud nextcloud-setup-start[645]: Update successful
[...]
Jul 14 11:59:39 SWcloud nextcloud-setup-start[640]: Update successful
```

Then, on Jul 14 I had some trouble upgrading to the next avail version (I guess it was from 21 to 22), but after some struggling with incompatible apps finally I got the new version running:

```
Jul 14 12:34:50 SWcloud nextcloud-setup-start[640]: Update successful

```

That should have been the last upgrade before this one I'm trying to complete.

I must add that I tried stopping/starting the container with the problematic instance of nextcloud via `systemctl [stop|start] container@SWcloud.service` and I got an error related to the database connection (`no route to host`):

```
-- Boot 12363e0b9a544c4ea032ae467641fff5 --
Aug 24 16:45:02 SWcloud systemd[1]: Starting nextcloud-setup.service...
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: An unhandled exception has been thrown:
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: Doctrine\DBAL\Exception: Failed to connect to the database: An exception occurred in the driver: SQLSTATE[08006] [7] could not connect to server: No route to host
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]:         Is the server running on host "pgsql001.local" (192.168.133.225) and accepting
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]:         TCP/IP connections on port 5432? in /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/DB/Connection.php:87
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: Stack trace:
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #0 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/doctrine/dbal/src/Connection.php(1486): OC\DB\Connection->connect()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #1 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/doctrine/dbal/src/Connection.php(1014): Doctrine\DBAL\Connection->getWrappedConnection()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #2 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/DB/Connection.php(231): Doctrine\DBAL\Connection->executeQuery('SELECT * FROM "...', Array, Array, NULL)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #3 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/doctrine/dbal/src/Query/QueryBuilder.php(210): OC\DB\Connection->executeQuery('SELECT * FROM "...', Array, Array)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #4 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/DB/QueryBuilder/QueryBuilder.php(287): Doctrine\DBAL\Query\QueryBuilder->execute()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #5 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppConfig.php(344): OC\DB\QueryBuilder\QueryBuilder->execute()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #6 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppConfig.php(109): OC\AppConfig->loadConfigValues()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #7 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppConfig.php(300): OC\AppConfig->getApps()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #8 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/legacy/OC_App.php(961): OC\AppConfig->getValues(false, 'installed_versi...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #9 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Server.php(685): OC_App::getAppVersions()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #10 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(160): OC\Server->OC\{closure}(Object(OC\Server))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #11 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(Pimple\Container))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #12 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(127): Pimple\Container->offsetGet('OC\\Memcache\\Fac...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #13 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/ServerContainer.php(136): OC\AppFramework\Utility\SimpleContainer->query('OC\\Memcache\\Fac...', false)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #14 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(56): OC\ServerContainer->query('OC\\Memcache\\Fac...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #15 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(182): OC\AppFramework\Utility\SimpleContainer->get('OC\\Memcache\\Fac...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #16 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(160): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #17 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(Pimple\Container))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #18 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(127): Pimple\Container->offsetGet('OCP\\ICacheFacto...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #19 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/ServerContainer.php(136): OC\AppFramework\Utility\SimpleContainer->query('OCP\\ICacheFacto...', false)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #20 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(56): OC\ServerContainer->query('OCP\\ICacheFacto...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #21 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Server.php(1050): OC\AppFramework\Utility\SimpleContainer->get('OCP\\ICacheFacto...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #22 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(160): OC\Server->OC\{closure}(Object(OC\Server))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #23 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(Pimple\Container))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #24 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(127): Pimple\Container->offsetGet('OCP\\Lock\\ILocki...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #25 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/ServerContainer.php(136): OC\AppFramework\Utility\SimpleContainer->query('OCP\\Lock\\ILocki...', false)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #26 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(56): OC\ServerContainer->query('OCP\\Lock\\ILocki...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #27 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Server.php(2010): OC\AppFramework\Utility\SimpleContainer->get('OCP\\Lock\\ILocki...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #28 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Files/View.php(118): OC\Server->getLockingProvider()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #29 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Server.php(433): OC\Files\View->__construct()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #30 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(160): OC\Server->OC\{closure}(Object(OC\Server))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #31 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(Pimple\Container))
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #32 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(127): Pimple\Container->offsetGet('OC\\Files\\Node\\H...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #33 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/ServerContainer.php(136): OC\AppFramework\Utility\SimpleContainer->query('OC\\Files\\Node\\H...', false)
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #34 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/AppFramework/Utility/SimpleContainer.php(56): OC\ServerContainer->query('OC\\Files\\Node\\H...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #35 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Server.php(1373): OC\AppFramework\Utility\SimpleContainer->get('OC\\Files\\Node\\H...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #36 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/base.php(594): OC\Server->boot()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #37 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/base.php(1083): OC::init()
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #38 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/console.php(48): require_once('/nix/store/6bqj...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #39 /nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/occ(11): require_once('/nix/store/6bqj...')
Aug 24 16:45:04 SWcloud nextcloud-setup-start[641]: #40 {main}
Aug 24 16:45:04 SWcloud systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 24 16:45:04 SWcloud systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 24 16:45:04 SWcloud systemd[1]: Failed to start nextcloud-setup.service.
```
But if I try to `nixos-container run SWcloud -- ping pgsql001.local` the host is responding, so probably the `no route to host` problem is "just" a timing problem doe to the networking service not being up when nextcloud-setup starts.

If I try to restart the nextcloud-setup afterwards, I get the error reported in my first report  (`Exception: Updates between multiple major versions and downgrades are unsupported.`): is it possible that the second error is connected to the `route not found` error?

**Important**: the complete error log I get from `nixos-container run SWcloud -- systemctl restart nextcloud-setup` is this:

```
Aug 24 16:57:32 SWcloud systemd[1]: Starting nextcloud-setup.service...
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Nextcloud or one of the apps require upgrade - only a limited number of commands are available
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: You may use your browser or the occ upgrade command to do the upgrade
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Setting log level to debug
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":1,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::setDebugLogLevel: Set log level to debug","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":0,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"core","method":"","url":"--","message":"starting upgrade from 22.0.0.11 to 22.1.0.1","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":3,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"{\"Exception\":\"Exception\",\"Message\":\"Updates between multiple major versions and downgrades are unsupported.\",\"Code\":0,\"Trace\":[{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Updater.php\",\"line\":130,\"function\":\"doUpgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[\"22.1.0.1\",\"22.0.0.11\"]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/core/Command/Upgrade.php\",\"line\":241,\"function\":\"upgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Command/Command.php\",\"line\":255,\"function\":\"execute\",\"class\":\"OC\\\\Core\\\\Command\\\\Upgrade\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":1009,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Command\\\\Command\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":273,\"function\":\"doRunCommand\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"OC\\\\Core\\\\Command\\\\Upgrade\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":149,\"function\":\"doRun\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Console/Application.php\",\"line\":209,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/console.php\",\"line\":99,\"function\":\"run\",\"class\":\"OC\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/occ\",\"line\":11,\"args\":[\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/console.php\"],\"function\":\"require_once\"}],\"File\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Updater.php\",\"Line\":231,\"CustomMessage\":\"Updates between multiple major versions and downgrades are unsupported.\"}","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":3,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::failure: Exception: Updates between multiple major versions and downgrades are unsupported.","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Exception: Updates between multiple major versions and downgrades are unsupported.
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Update failed
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Maintenance mode is kept active
Aug 24 16:57:33 SWcloud nextcloud-setup-start[718]: Resetting log level
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":3,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::updateEnd: Update failed","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":1,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::maintenanceActive: Maintenance mode is kept active","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud Nextcloud[718]: {"reqId":"ywgJqiyXWbJKXEtp8dtx","level":1,"time":"2021-08-24T14:57:33+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::resetLogLevel: Reset log level to Debug(0)","userAgent":"--","version":"22.0.0.11"}
Aug 24 16:57:33 SWcloud systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=5/NOTINSTALLED
Aug 24 16:57:33 SWcloud systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 24 16:57:33 SWcloud systemd[1]: Failed to start nextcloud-setup.service.
```

The status returned by `nextcloud-setup.service` is `status=5/NOTINSTALLED`: why not installed?

What do you think, please?

Thank you for your support! Giovanni.
