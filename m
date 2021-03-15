From: "ch1bo" <ch1bo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Mon, 15 Mar 2021 08:01:53 +0000
Message-ID: <114468.c799203604@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-799203604
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the cache directory kicks off the login workflow and after granting access the client does synchronize! However, as soon as I open the "settings", it sometimes crashes (no log of such a case). Also if it does not crash it takes a bit and the following log lines seem to relate:
```
2021-03-15 09:00:24:511 [ info nextcloud.sync.credentials.keychainchunk ]:	Backend unavailable (yet?) Retrying in a few seconds. "Unknown error"
2021-03-15 09:00:24:987 [ warning default ]:	qrc:/qml/src/gui/tray/UserLine.qml:227:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
2021-03-15 09:00:34:390 [ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "proxy-password" chunk "0" "Unknown error"
2021-03-15 09:00:34:390 [ warning nextcloud.sync.credentials.keychainchunk ]:	ReadPasswordJob failed with "Unknown error"
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:394 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::bindValue ]:	SQL bind 1 QVariant(int, 3)
2021-03-15 09:00:34:396 [ debug nextcloud.sync.database.sql ]	[ OCC::SqlQuery::exec ]:	SQL exec "SELECT path FROM selectivesync WHERE type=?1"
2021-03-15 09:00:34:396 [ info nextcloud.gui.account.settings ]:	Account "ch1bo@nextcloud.ncoding.at" Client Side Encryption false
2021-03-15 09:00:34:399 [ warning default ]:	QFSFileEngine::open: No file name specified
2021-03-15 09:00:34:399 [ warning qt.svg ]:	Cannot open file '', because: No file name specified
2021-03-15 09:00:34:404 [ warning default ]:	QFSFileEngine::open: No file name specified
2021-03-15 09:00:34:404 [ warning qt.svg ]:	Cannot open file '', because: No file name specified
2021-03-15 09:00:34:408 [ info nextcloud.sync.accessmanager ]:	2 "" "https://nextcloud.ncoding.at/ocs/v1.php/cloud/user?format=json" has X-Request-ID "7e204730-0970-48bb-bea0-b45074fa8197"
2021-03-15 09:00:34:408 [ debug nextcloud.sync.cookiejar ]	[ OCC::CookieJar::cookiesForUrl ]:	QUrl("https://nextcloud.ncoding.at/ocs/v1.php/cloud/user?format=json") requests: (QNetworkCookie("oc_sessionPassphrase=2ecVoeirbuXh0euzNK0GHs3N5ydP6AfDjKCzSBQrxXUpjdhK5zVZk8btf3tjJZd2sUOmrLg4o%2B6ldu%2FQdK7pChwiy2lZZokEFlRx7JBCrY0vw9gdIP6eyfL4Xc3kpODY; secure; HttpOnly; domain=nextcloud.ncoding.at; path=/"), QNetworkCookie("__Host-nc_sameSiteCookielax=true; secure; HttpOnly; expires=Fri, 31-Dec-2100 23:59:59 GMT; domain=nextcloud.ncoding.at; path=/"), QNetworkCookie("__Host-nc_sameSiteCookiestrict=true; secure; HttpOnly; expires=Fri, 31-Dec-2100 23:59:59 GMT; domain=nextcloud.ncoding.at; path=/"), QNetworkCookie("oc9k04drwqbu=7dd92eb333dbb4ce6c3ca213ada5cea7; secure; HttpOnly; domain=nextcloud.ncoding.at; path=/"))
2021-03-15 09:00:34:409 [ info nextcloud.sync.networkjob ]:	OCC::JsonApiJob created for "https://nextcloud.ncoding.at" + "ocs/v1.php/cloud/user" "OCC::UserInfo"
2021-03-15 09:00:34:425 [ warning default ]:	qrc:/qml/src/gui/tray/UserLine.qml:227:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
2021-03-15 09:00:34:544 [ info nextcloud.sync.credentials.webflow ]:	request finished
2021-03-15 09:00:34:544 [ info nextcloud.sync.networkjob.jsonapi ]:	JsonApiJob of QUrl("https://nextcloud.ncoding.at/ocs/v1.php/cloud/user?format=json") FINISHED WITH STATUS "OK"

```
(You see the 10sec delay there)
