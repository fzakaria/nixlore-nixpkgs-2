From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix: Support for 6.0
Date: Tue, 21 Mar 2023 12:36:57 +0000
Message-ID: <196451.c1477765502@nixpkgs.nixlore.dev>
In-Reply-To: <196451@nixpkgs.nixlore.dev>
References: <196451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196451#issuecomment-1477765502
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @andreaswolf , @aanderse ,
what is the status of this PR? Can we move this forward?

It's seems that Zabbix v5, which currently included in nixpkgs, does not support PHP >= v8. I did an update of my zabbix server instance to NixOS v22.11 and the service is now broken:

```
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->initDB() → DBconnect() → PostgresqlDbBackend->init() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_parameter_status(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->initDB() → DBconnect() → PostgresqlDbBackend->init() → pg_parameter_status() in include/classes/db/PostgresqlDbBackend.php:249]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->initDB() → DBconnect() → DbBackend->checkDbVersion() → PostgresqlDbBackend->checkDbVersionTable() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->initDB() → DBconnect() → DbBackend->checkDbVersion() → PostgresqlDbBackend->checkDbVersionTable() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->initDB() → DBconnect() → DbBackend->checkDbVersion() → PostgresqlDbBackend->checkDbVersionTable() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->authenticateUser() → CWebUser::checkAuthentication() → CApiWrapper->__call() → CFrontendApiWrapper->callMethod() → CApiWrapper->callMethod() → CFrontendApiWrapper->callClientMethod() → CLocalApiClient->callMethod() → CUser->checkAuthentication() → DB::select() → DB::makeSql() → DB::createSelectQueryParts() → DB::applyQueryFilterOptions() → dbConditionString() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->authenticateUser() → CWebUser::checkAuthentication() → CApiWrapper->__call() → CFrontendApiWrapper->callMethod() → CApiWrapper->callMethod() → CFrontendApiWrapper->callClientMethod() → CLocalApiClient->callMethod() → CUser->checkAuthentication() → DB::update() → DB::checkValueTypes() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->authenticateUser() → CWebUser::checkAuthentication() → CApiWrapper->__call() → CFrontendApiWrapper->callMethod() → CApiWrapper->callMethod() → CFrontendApiWrapper->callClientMethod() → CLocalApiClient->callMethod() → CUser->checkAuthentication() → DB::update() → dbConditionString() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    setcookie(): Passing null to parameter #5 ($domain) of type string is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->authenticateUser() → CWebUser::checkAuthentication() → CWebUser::setSessionCookie() → zbx_setcookie() → setcookie() in include/func.inc.php:107]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → CViewHelper::loadSidebarMode() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → CController->run() → CControllerDashboardView->doAction() → CControllerDashboardView->getDashboard() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → CController->run() → CControllerDashboardView->doAction() → CControllerDashboardView::getWidgets() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → CController->run() → CControllerDashboardView->doAction() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → CController->run() → CControllerDashboardView->doAction() → getTimeSelectorPeriod() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → CController->run() → CControllerDashboardView->doAction() → getTimeSelectorPeriod() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
    pg_escape_string(): Automatic fetching of PostgreSQL connection is deprecated [zabbix.php:21 → require_once() → ZBase->run() → ZBase->processRequest() → ZBase->processResponseFinal() → CView->getOutput() → include() → CView->getLayoutMode() → CViewHelper::loadLayoutMode() → CProfile::get() → zbx_dbstr() → pg_escape_string() in include/db.inc.php:902]
```

Unfortunately it is not possible to downgrade to PHP v7.* because this version is not included in nixpkgs anymore.

I think we should also somehow freeze and define the php package version in the zabbix nix module. What do you think? I can try to help with getting this merged.

Thanks!
Ota
